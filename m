From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mailman: make Postfix support optional (provided you configure the MTA yourself)
Date: Sun, 29 Nov 2020 21:00:50 +0000
Message-ID: <105397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105397
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #102641. Backward compatibility is provided: merging this PR will not result in any changes to the system besides the manual.

###### To Do
 - [x] Documentation
   - We need more awareness around `cfg.settings.mta` for this PR to be useful
   - The new `cfg.enablePostfix` option should clearly explain how to configure Mailman with other MTAs
 - [x] Error messages may need some refining
 - [ ] Tests for Mailman?
   - I think we need to cover Mailman with NixOS tests, including integration with other MTAs. It may be out of scope for this PR though.

###### How to test this
The following is a `configuration.nix` file that works the same with or without this PR being merged. You can build it using the tip of this branch as Nixpkgs or the master at the time of filing this PR - the derivation hash should stay EXACTLY the same.
```nix
# Build the test configuration from the base branch (pinned for convenience here)
nix-repl> old = ((builtins.getFlake "github:NixOS/nixpkgs/23a5371532aed94099834e46058a7e307c3dda87").lib.nixosSystem { modules = [ ./test-configuration.nix ]; }).config.system.build.vm
# Build from this PR
nix-repl> new = ((builtins.getFlake "github:kisik21/nixpkgs/mailman-other-mta-support").lib.nixosSystem { modules = [ ./test-configuration.nix ]; }).config.system.build.vm
# Ensure the produced output is the same
nix-repl> old == new
true
```
  `configuration.nix` listing for testing backwards compatibility
```nix
{ config, pkgs, lib, ... }:
{
  imports = [
    # Unify flake and non-flake suffixes
    # Taken from https://github.com/NixOS/nixpkgs/issues/101622#issuecomment-716516561
    ({ config, lib, ... }: with lib; {
      system.nixos.revision = mkForce null;
      system.nixos.versionSuffix = mkForce "pre-git";
    })
    # Disable the manual to prevent it from breaking the comparison
    # We only need to compare the functional differences between systems
    # Not the range of available options
    ({ config, lib, ... }: with lib; {
      documentation.nixos.enable = false;
    })
  ];
  services = {
    postfix = {
      enable = true;
      relayDomains = [
        "hash:/var/lib/mailman/data/postfix_domains"
      ];
      config = {
        transport_maps = [
          "hash:/var/lib/mailman/data/postfix_lmtp"
        ];
        local_recipient_maps = [
          "hash:/var/lib/mailman/data/postfix_lmtp"
        ];
      };
    };
    mailman = {
      enable = true;
      siteOwner = "postmaster@fireburn.ru";
    };
  };
}
```
The following is a rough example of a minimal working Exim with Mailman config. Warning: this is untested, use at your own risk! :3

  `mailman-with-exim.nix`
```nix
{ config, lib, pkgs, ... }:
{
  services = {
    mailman = {
      enable = true;
      siteOwner = "postmaster@fireburn.ru";
      enablePostfix = false;
      settings.mta = {
        incoming = "mailman.mta.exim4.LMTP";
        outgoing = "mailman.mta.deliver.deliver";
        lmtp_host = "localhost";
        lmtp_port = "8024";
        smtp_host = "localhost";
        smtp_port = "25";
        configuration = "python:mailman.config.exim4";
      };
    };
    exim = {
      enable = true;
      config = ''
        primary_hostname = mail.fireburn.ru
        domainlist local_domains = fireburn.ru : *.fireburn.ru
        domainlist relay_to_domains = :
        domainlist mm_domains = lists.fireburn.ru
        hostlist relay_from_hosts = <; localhost

        acl_smtp_rcpt = acl_check_rcpt
        .ifdef _HAVE_PRDR
        acl_smtp_data_prdr = acl_check_prdr
        .endif
        acl_smtp_data = acl_check_data

        never_users = root : nobody
        host_lookup = *
        dns_dnssec_ok = 1

        .ifdef _HAVE_PRDR
        prdr_enable = true
        .endif

        qualifyDomain = fireburn.ru
        log_selector = +smtp_protocol_error +smtp_syntax_error +tls_certificate_verified
        ignore_bounce_errors_after = 2d
        timeout_frozen_after = 7d
        check_rfc2047_length = false
        rfc1413_hosts =

        begin acl
        acl_check_rcpt:
          accept hosts = :
                 control = dkim_disable_verify

          deny message = Restricted chars in address
               domains = +local_domains
               local_parts = ^[.] : ^.*[@%!/|]

          deny message = Restricted chars in address
               domains = !+local_domains
               local_parts = ^[./|] : ^.*[@%!] : ^.*/\\.\\./

          accept local_parts = postmaster
                 domains = +local_domains
          require verify = sender

          accept hosts = +relay_from_hosts
                 control = submission
                 control = dkim_disable_verify

          require message = nice hosts say HELO first
                  condition = ''${if def:sender_helo_name}

          require message = relay not permitted
                  domains = +local_domains : +relay_to_domains

          require verify = recipient
          accept

        .ifdef _HAVE_PRDR
        acl_check_prdr:
          warn set acl_m_did_prdr = y
          accept
        .endif

        acl_check_data:
          deny message = max line length exceeded
               condition = ''${if > {$max_received_linelength}{998}}

          deny message = header syntax
               log_message = header syntax ($acl_verify_message)
               !verify = header_syntax

          accept

        begin routers
        dnslookup:
          driver = dnslookup
          domains ! +local_domains
          transport = remote_smtp
          ignore_target_hosts = <; 0.0.0.0 ; 127.0.0.0/8 ; ::1
          dnssec_request_domains = *
          no_more

        system_aliases:
          driver = redirect
          allow_fail
          allow_defer
          data = ''${lookup{$local_part}lsearch{/etc/aliases}}
          user = exim
          file_transport = address_file
          pipe_transport = address_pipe

        mailman3_router:
          driver = accept
          domains = +mm_domains
          require_files = /var/lib/mailman/lists/''${local_part}.''${domain}
          local_part_suffix_optional
          local_part_suffix = \
            -bounces   : -bounces+* : \
            -confirm   : -confirm+* : \
            -join      : -leave     : \
            -owner     : -request   : \
            -subscribe : -unsubscribe
          transport = mailman3_transport

        userforward:
          driver = redirect
          check_local_user
          local_part_suffix = +* : -*
          local_part_suffix_optional
          file = $home/.forward
          allow_filter
          no_verify
          no_expn
          check_ancestor
          file_transport = address_file
          pipe_transport = address_pipe
          reply_transport = address_reply

        localuser:
          driver = accept
          check_local_user
          local_part_suffix = +* : -*
          local_part_suffix_optional
          transport = local_delivery
          cannot_route_message = This user isn't known in these lands

          begin transports
          remote_smtp:
            driver = smtp
            message_size_limit = ''${if > {$max_received_linelength}{998} {1} {0}
          .ifdef _HAVE_DANE
            dnssec_request_domains = *
            hosts_try_dane = *
          .endif
          .ifdef _HAVE_PRDR
            hosts_try_prdr = *
          .endif

          local_delivery:
            driver = appendfile
            directory = $home/Maildir/
            delivery_date_add
            envelope_to_add
            return_path_add
            create_directory
            maildir_format

          address_pipe:
            driver = pipe
            return_fail_output

          address_file:
            driver = appendfile
            delivery_date_add
            envelope_to_add
            return_path_add

          address_reply:
            driver = autoreply

          mailman3_transport:
            driver = smtp
            protocol = lmtp
            allow_localhost
            hosts = localhost
            port = MM3_LMTP_PORT
            rcpt_include_affixes = true

          begin retry
          # Address or Domain    Error       Retries
          # -----------------    -----       -------
          *                      *           F,2h,15m; G,16h,1h,1.5; F,4d,6h
          begin rewrite
          begin authenticators
      '';
    };
  };
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (**evaluated only**, did not build nor test)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105397
base-commit: 41cdb14aac470c1ae1c917e2d23b1a3cf9d77818
