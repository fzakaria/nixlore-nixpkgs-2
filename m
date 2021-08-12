From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Thu, 12 Aug 2021 03:04:37 +0000
Message-ID: <130652.rc687331899@nixpkgs.nixlore.dev>
In-Reply-To: <130652.rc683794503@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.rc683794503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r687331899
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

I'm getting a log output for KeyringHelper in `.config/1Password/logs/BrowserSupport/KeyringHelper/1Password_rCURRENT.log`:
`
INFO  2021-08-12T04:34:51.380 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:144] initalizing keyring helper
ERROR 2021-08-12T04:34:51.384 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:150]
                keyring helper detected it was not running as root. This could lead to credentials being compromised, aborting!
                Permissions found: EUID: 1000, EGID: 100
`

Maybe 1Password is running as User?

BrowserHelper-Log show that it's failing because of KeyringHelper:
`
WARN  2021-08-12T04:34:51.385 main(ThreadId(1)) [1P:foundation/op-linux/src/kernel_keyring.rs:824] failed to initialize keyring helper, its functionality will be unavailable: Io(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })
ERROR 2021-08-12T04:34:51.390 main(ThreadId(1)) [1P:native-messaging/op-browser-support/src/main.rs:72] CodecError(Linux(KeyNotFound))
	Happened in: native-messaging/op-browser-support/src/main.rs:235
INFO  2021-08-12T04:34:51.390 main(ThreadId(1)) [1P:native-messaging/op-browser-support/src/main.rs:88] Shutting down 1Password-BrowserSupport 8.1.2-82.BETA production build no. 80102082.
`
