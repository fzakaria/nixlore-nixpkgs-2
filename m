From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Fri, 16 Jun 2023 09:41:46 +0000
Message-ID: <237972.rc1232027748@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1231616279@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1231616279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1232027748
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/windows10-icons/default.nix b/pkgs/data/icons/windows10-icons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +      do install -d $dir $out/share/icons/windows10/$dir
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Windows 10 icon theme";
> +    homepage = "http://b00merang.weebly.com/windows-10.html";
> +    license = licenses.gpl3;

I'm not really sure.

There is lots of unfree software in nixpkgs. Marking software as unfree results in the CI not building it and hence it not being available in the NixOS binary cache. It will be transparently built on the users' machines.

For this reason I think including anything in nixpkgs should be legally fine as long as it's marked as unfree -- NixOS infrastructure won't touch it, so it essentially is the same as just linking to the project. I'm not a lawyer and this is not legal advice.

Whether we want to include things that are pretty much blatant copyright infringement in nixpkgs is another thing. I can't find a precedent for this at first glance, but there probably has been one.
