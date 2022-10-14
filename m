From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: test the interpreter
Date: Fri, 14 Oct 2022 02:01:31 +0000
Message-ID: <195869.rc995267782@nixpkgs.nixlore.dev>
In-Reply-To: <195869.patch.363be578dce4@nixpkgs.nixlore.dev>
References: <195869@nixpkgs.nixlore.dev> <195869.patch.363be578dce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195869#discussion_r995267782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  checkWrapping = pkgs.runCommandLocal "test-${lua.name}" ({
> +    }) (''
> +      grep -- 'LUA_PATH=' ${wrappedHello}/bin/hello
> +      touch $out
> +    '');
> +
> +})
> +

```suggestion
  pkgs.recurseIntoAttrs ({
    checkAliases = runTest lua {
      name = "check-aliases";
      command = ''
        generated=$(lua -e 'print(package.path)')
        golden_LUA_PATH='./share/lua/${lua.luaversion}/?.lua;./?.lua;./?/init.lua'
        assertStringEqual "$generated" "$golden_LUA_PATH"
      '';
    };

  checkWrapping = pkgs.runCommandLocal "test-${lua.name}" ({
  }) (''
    grep -- 'LUA_PATH=' ${wrappedHello}/bin/hello
    touch $out
  '');
})
```
