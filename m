From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Thu, 12 Aug 2021 02:52:25 +0000
Message-ID: <130652.rc687328182@nixpkgs.nixlore.dev>
In-Reply-To: <130652.rc683794503@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.rc683794503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r687328182
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
> @@ -0,0 +1,61 @@
> [...]
> +        _1password-browser-support = {
> +          # source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport";
> +          source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport-Real";
> +          owner = "root";
> +          group = "onepassword";
> +          # permissions = "u+rxs,g+rxs,o+rx";
> +          # capabilities = "cap_setpcap+ep";
> +          setuid = true;

Yeah I understand, but if KeyringHelper is required it can't work as far as I understand, 1Password confirmed an issue (with an older release but haven't heard news) with Binary Verification when KeyringHelper can't be suid directly/is suid by wrapper like in NixOS.

Current relevant log entry from last Beta `8.1.2-82.BETA`:
`
WARN  2021-08-12T02:51:32.972 op_executor:invocation_loop(ThreadId(22)) [1P:foundation/op-linux/src/kernel_keyring.rs:824] failed to initialize keyring helper, its functionality will be unavailable: Io(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })
`

Old error for reference (from above):
`
ERROR 2021-07-19T20:39:11.506 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:174] failed to verify keyring helper process permissions, aborting: BinaryPermissions
WARN 2021-07-19T20:39:11.506 op_executor:invocation_loop(ThreadId(20)) [1P:foundation/op-linux/src/kernel_keyring.rs:824] failed to initialize keyring helper, its functionality will be unavailable: Io(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })
`
