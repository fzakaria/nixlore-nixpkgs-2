From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:39:28 +0000
Message-ID: <124181.rc638111925@nixpkgs.nixlore.dev>
In-Reply-To: <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638111925
X-GitHub-Login: markuskowa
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

The license in that document is not very specific/clear. It actually reads like a BSD 3-clause license (which would be a free license and should allow for access to the source code). I think it is OK now as it is. We are on the safe side with `unfree`.
