From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: install default config
Date: Mon, 16 May 2022 09:33:26 +0000
Message-ID: <172896.c1127445800@nixpkgs.nixlore.dev>
In-Reply-To: <172896@nixpkgs.nixlore.dev>
References: <172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172896#issuecomment-1127445800
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails with
> 
> ```
> proxychains-ng> make: *** No rule to make target '/nix/store/hz9y82pmhjnjpp4kqg5j1mpvmywn7b1n-proxychains-ng-4.16/share/zsh/site_functions/_proxychains4', needed by 'install-zsh-completion'.  Stop.
> ```

I can reproduce this. It seems that the new patch renamed the file but `make` can not recognize it (strange behavior of make, encountered similar thing before). I tried not to patch it and it worked.

```
  src = fetchFromGitHub {
    owner = "rofl0r";
    repo = pname;
    rev = "9b42da71f4df7b783cf07a58ffa095e293c43380";
    sha256 = "sha256-FIjPQMvTTYAMv9g1+QrOyIYoylr+gyJ/8OuWknnPYd4=";
  };  
```
This can build successfully with 
```
./tools/install.sh -D -m 644 completions/_proxychains4 /nix/store/q3inc51xlfb7dv4d9b1g8hcnn5w7g0ii-proxychains-ng-tmp/share/zsh/site_functions/_proxychains4
```

So I suggest adding only `install-config` this time. When `proxychains-ng` releases `4.17` we could add `install-zsh-completion`
