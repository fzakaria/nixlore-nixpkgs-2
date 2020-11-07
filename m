From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebral-debugger: init at 3.1.0
Date: Sat, 07 Nov 2020 16:29:13 +0000
Message-ID: <103027.c723465825@nixpkgs.nixlore.dev>
In-Reply-To: <103027@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027#issuecomment-723465825
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000 . I have fixed the things you commented I believe :-)

Hm.. I am not sure what is meant with the `1 package marked as broken and skipped` part. The problem is that electron 4 is broken due to security issues. To enable it, you have to do this in `~/.config/nixpkgs/config.nix` :

```nix
{
   permittedInsecurePackages = [
     "electron-4.2.12"
   ];
}
```

This is of course very unfortunate, but dealing with more or less legacy software often is ..

There is also an error reported: `dev-app-update.yaml` found ..

This does not seem to affect the use of the tool. I think it is something electron provides, that I am not sure would work in nixpkgs anyways ..
