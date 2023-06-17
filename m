From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Sat, 17 Jun 2023 14:40:14 +0000
Message-ID: <237197.rc1233072734@nixpkgs.nixlore.dev>
In-Reply-To: <237197.rc1225950498@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.rc1225950498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1233072734
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ln -s ${abcmidi}/bin/midi2abc $out/share/easyabc/bin/midi2abc
> +    ln -s ${abcmidi}/bin/abc2abc $out/share/easyabc/bin/abc2abc
> +    ln -s ${abcm2ps}/bin/abcm2ps $out/share/easyabc/bin/abcm2ps
> +
> +    makeWrapper ${python39.interpreter} $out/bin/easyabc \
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/easyabc" \
> +      --add-flags "-O $out/share/easyabc/easy_abc.py"
> +  '';

applied in https://github.com/NixOS/nixpkgs/pull/237197/commits/5fa3e97bef6ce3b29331a1d0cfc006132d3c79ed
