From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssmtp: last configuration line not taken into account
Date: Wed, 02 Dec 2020 15:31:40 +0000
Message-ID: <105704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105704
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Not all configuration parameters specified in `services.ssmtp.*` are taken into account by ssmtp.
The option corresponding to the last written line is systematically ignored.
It looks like this is because the current writer doesn't add a trailing `\n` to the configuration file, which is required by ssmtp's picky parser.

**To Reproduce**
Steps to reproduce the behavior:

1. Configure ssmtp with something like:

```nix
{
    services.ssmtp = {
      enable = true;
      authUser = "test";
      authPassFile = "/secret";
      hostName = "hostname";
      domain = "domain.tld";
      useTLS = true;
      useSTARTTLS = true;
      root = "test@test";
    };
}
```

2. Observe that this results in the following content in `/etc/ssmtp/ssmtp.conf`, with the `\n` made explicit below:

```ini
AuthPassFile=/secret\n
AuthUser=test\n
FromLineOverride=YES\n
MailHub=hostname\n
UseSTARTTLS=YES\n
UseTLS=YES\n
rewriteDomain=domain.tld\n
root=test@test
```

The last configuration key is `root=` which should overwrite emails for `root`.

3. Try to send a test email to `root` using ssmtp's sendmail:

```sh
echo -e "Subject: TEST\n\nTEST" | sendmail -v root
```

The recipient is __not__ overridden with the defined address.

**Expected behavior**
All configuration keys should be taken into account.
In the example above, the recipient should have been overridden.

**Additional context**
This really is a problem with the ssmtp program, but given that it is unmaintained, it would be simpler to adapt the module instead.
The ssmtp module and package should eventually both be replaced with something like msmtp.

**Notify maintainers**
???

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2105.3c72bb875e6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager-20.09, nixos-20.09.2105.3c72bb875e6, nixos-unstable-21.03pre255513.8ee7c2505f9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- services.ssmtp.*
# a list of nixos modules affected by the problem
module:
- programs/ssmtp.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105704
