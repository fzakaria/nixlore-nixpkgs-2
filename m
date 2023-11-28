From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 28 Nov 2023 23:36:52 +0000
Message-ID: <260241.rc1408544248@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1408533681@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1408533681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1408544248
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -328,16 +348,23 @@ def main() -> None:
>      parser.add_argument('default_config', metavar='DEFAULT-CONFIG', help='The default @distroName@ config to boot')
>      args = parser.parse_args()
>  
> +    subprocess.check_call("@checkMountpoints@")

Sorry my eyes got tricked by the way github was showing the diff, I thought it was at the end of the `install_bootloader()` function. This is perfectly fine. I'll finish the review tomorrow when I am less tired.
