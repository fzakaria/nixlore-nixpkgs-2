From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-fprintd: init at 0.6
Date: Fri, 04 Feb 2022 19:14:33 +0000
Message-ID: <157807.rc799745246@nixpkgs.nixlore.dev>
In-Reply-To: <157807.rc799060215@nixpkgs.nixlore.dev>
References: <157807@nixpkgs.nixlore.dev> <157807.rc799060215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157807#discussion_r799745246
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/open-fprintd/default.nix b/pkgs/tools/security/open-fprintd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    wrapPythonProgramsIn "$out/lib/open-fprintd" "$out $pythonPath"
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Fprintd replacement which allows you to have your own backend as a standalone service";
> +    homepage = "https://github.com/uunicorn/open-fprintd";
> +    license = licenses.gpl2;

Ah I see. [The package repo](https://github.com/uunicorn/open-fprintd) only contains a COPYING file, which from the instructions in the linked thread, is not sufficient to distinguish between the two. I will change it to the more restrictive `gpl2Only` until we determine otherwise.

I see that this `<license>Only` pattern is briefly mentioned in [the manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-license), but isn't mentioned at all in CONTRIBUTING.md. Not sure if you see a lot of first-time requesters missing this, but I wonder if it's worth adding a little blurb that just the license name is not sufficient in one or both of those places.
