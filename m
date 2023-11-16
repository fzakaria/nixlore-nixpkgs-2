From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Thu, 16 Nov 2023 11:52:31 +0000
Message-ID: <226365.c1814296639@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-1814296639
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there anyway to pin it down or target interfaces that start with podman or something?
> 
> ```nix
> networking.firewall.interfaces."podman-+".allowedUDPPorts = [ 53 ];
> ```

I think it should be

```
networking.firewall.interfaces."podman+".allowedUDPPorts = [ 53 ];
```

That‘s what worked for me.
