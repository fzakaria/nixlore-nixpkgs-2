From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online is not waiting for a connection to be ready
Date: Tue, 21 Dec 2021 22:10:50 +0000
Message-ID: <133063.c999127686@nixpkgs.nixlore.dev>
In-Reply-To: <133063@nixpkgs.nixlore.dev>
References: <133063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133063#issuecomment-999127686
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kvtb @Artturin I end up add this configuration:

```nix
{
  networking.networkmanager.extraConfig = ''
    [connectivity]
    uri=http://google.com/generate_204
    response=
    interval=30
  '';
}
```

For a continuously connectivity check, rather than let it block my `network-online.target` . In case I want to start `docker.service` when I'm offline.
