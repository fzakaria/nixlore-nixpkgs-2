From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 17:02:49 +0000
Message-ID: <124181.rc638126087@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc638111925@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc638111925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638126087
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = with lib; {
> +    description = "SDRplay API";
> +    longDescription = ''
> +      Proprietary library and api service for working with SDRplay devices. For documentation and licensing details see
> +      https://www.sdrplay.com/docs/SDRplay_API_Specification_v${lib.concatStringsSep "." (lib.take 2 (builtins.splitVersion version))}.pdf
> +    '';
> +    homepage = "https://www.sdrplay.com/downloads/";
> +    license = licenses.unfree;

Now that you mention it. That license looks rather different compared to the one that ships in the `.run` binary. I should have checked that more carefully. I posted the shipped one in a [gist](https://gist.github.com/pmenke-de/48009d91317a449042867f4def544e46) as it seems you otherwise need to download and extract that binary to obtain it.
