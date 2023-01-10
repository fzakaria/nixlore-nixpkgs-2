From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 01:32:41 +0000
Message-ID: <208747.rc1065254639@nixpkgs.nixlore.dev>
In-Reply-To: <208747.rc1064207990@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.rc1064207990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1065254639
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -402,6 +402,139 @@ rec {
> [...]
> +        else if isBool x then
> +          bool ind x
> +        else if isInt x then
> +          num ind x
> +        else if isFloat x then
> +          num ind x
> +        else if isString x then
> +          if isNumber x then

Playing with https://github.com/PixlOne/logiops/blob/master/logid.example.cfg as an example.
```
devices = [
  {
    #<snip> out direct translations
    buttons = [
      {
        cid: (toLibConfig.mkOctal "0xc3");
        action =
          {
            type: "Gestures";
            gestures: [
              {
                direction: "Up";
                mode: "OnRelease";
                action =
                {
                  type: "Keypress";
                  keys: (toLibConfig.mkArray ["KEY_UP"]);
                };
              }
            ];
          };
      }
    ];
  }
];

#nesting would also need to work
(toLibConfig.mkArray [(toLibConfig.mkOctal "0x3")]);
```
Is that the sort of wrappers you have in mind @roberth?
