From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: fixes
Date: Fri, 18 Feb 2022 07:16:27 +0000
Message-ID: <159366.c1044045586@nixpkgs.nixlore.dev>
In-Reply-To: <159366@nixpkgs.nixlore.dev>
References: <159366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159366#issuecomment-1044045586
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error add package `luadbi-mysql`
```
  withExtraLuaPackages = [ pkgs.luajitPackages.luadbi-mysql ];
```
```
error: attempt to call something which is not a function but a list

       at /home/lafiel/works/src-nix/nixpkgs/pkgs/servers/xmpp/prosody/default.nix:21:8:

           20|     ++ lib.optional withDBI p.luadbi
           21|     ++ withExtraLuaPackages p
             |        ^
           22|   );

```

```
  withExtraLuaPackages = [ "luadbi-mysql" ];
```
```
error: attempt to call something which is not a function but a list

       at /home/lafiel/works/src-nix/nixpkgs/pkgs/servers/xmpp/prosody/default.nix:21:8:

           20|     ++ lib.optional withDBI p.luadbi
           21|     ++ withExtraLuaPackages p
             |        ^
           22|   );

```
