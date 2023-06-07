From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 07 Jun 2023 08:34:55 +0000
Message-ID: <231229.rc1221158233@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1220866927@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1220866927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1221158233
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with lib; {
> +    description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
> +    homepage = "https://www.frida.re";
> +    license = licenses.wxWindows;
> +    maintainers = with maintainers; [ s1341 ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}

While we don't have consensus on `with` I think getting less nested `with`'s is a good thing that should be fairly uncontroversial.
You'll note that `with` is still used in the suggested code, just localised.

What we have now is a situation where everyone just blindly copy & paste expressions assuming that whatever else they can find in nixpkgs follows good practice.

I don't think we need consensus to suggest not adding more code smells.
