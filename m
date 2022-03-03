From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Thu, 03 Mar 2022 12:54:14 +0000
Message-ID: <151479.rc818627018@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc815901985@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc815901985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r818627018
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "Fast and multi-platform Spotify client with native GUI";
> +    homepage = "https://github.com/jpochyla/psst";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.vbrandl ];
> +  };
> +
> +  buildInputs = with pkgs; [

What's the reason, why you proposed this change? If I don't put `with pkgs;` before the list, I have to list all the inputs as `pkgs.pkg-config` and so on, when using `nix-build -A psst`. Is there any difference between the two or is it just best practice?
