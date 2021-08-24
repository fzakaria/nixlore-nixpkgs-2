From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Tue, 24 Aug 2021 14:13:15 +0000
Message-ID: <135557.c904680065@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-904680065
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further, I added another service like:

```nix
{
  systemd.services."several-foos" = {
      requires = [ "foo@fizz" "foo@buzz" ]; 
      wantedBy = [ "default.target" ];
      script = ''
      
      '';
 }
```

and `several-foos` starts but `foo@fizz` and `foo@buzz` do not get started.
