From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 17:01:26 +0000
Message-ID: <119110.c817973781@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-817973781
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Izorkin/nixpkgs/commit/fcfa1b7ba7c5a866f6aee5578dde18d7601a8a37

You method has the disadvantage that if you e.g. want to use a unix socket for local connection but don't want to get the redis database created automatically because you want to configure something differently it wouldn't work. (I know that this is not possible in this simple case as there is not much to configure)

Also if the host and port defaults would change from the official default.yaml it would break and I don't think it harms to just override with the same values.

Also if you want to use a different port locally your code breaks.

I need to test my variant more but as far as I understood you host and port should be set to empty if you want to use the unix socket.

My defaults may be useful (but maybe need some tweaking) to allow the following simple configurations:
```nix
{
  host = "8.8.8.8";
}
```
or
```nix
{
  host = "8.8.8.8";
  port = 1234;
}
```
or
```nix
{
  createLocally = true;
}
```
or
```nix
{
  createLocally = true;
  enableUnixSocket = false;
}
```
or
```nix
{
  createLocally = true;
  enableUnixSocket = false;
  port = 1234;
}
```
But if they are too complicated we can also keep the current ones.

Maybe somebody else has an opinion?
