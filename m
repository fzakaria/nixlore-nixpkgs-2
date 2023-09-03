From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: disable faulty tests
Date: Sun, 03 Sep 2023 18:05:06 +0000
Message-ID: <253082.rc1314296479@nixpkgs.nixlore.dev>
In-Reply-To: <253082.rc1314290234@nixpkgs.nixlore.dev>
References: <253082@nixpkgs.nixlore.dev> <253082.rc1314290234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253082#discussion_r1314296479
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      # https://github.com/neomutt/neomutt/issues/3773#issuecomment-1493295144
>      ./fix-open-very-large-mailbox.patch
> +    # Cherry-pick https://github.com/neomutt/neomutt/pull/3933
> +    ./disable-faulty-char-tests.patch

Ah, I thought this was neater because the patch doesn't cleanly apply (specifically the `.github/workflows/macos.yml` hunk fails to apply)
