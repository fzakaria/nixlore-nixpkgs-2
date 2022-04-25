From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Mon, 25 Apr 2022 13:10:42 +0000
Message-ID: <111746.c1108552009@nixpkgs.nixlore.dev>
In-Reply-To: <111746@nixpkgs.nixlore.dev>
References: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746#issuecomment-1108552009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use sops and I've had a related issue where I can only reference the path to the token. I ended up with:
 ```
        registrationConfigFile = "/dev/null";  # nix asks for it
        registrationFlags = [
          "--url ${gitlabUrl}"
          "--token $(cat /run/secrets/${runnerName}/nix)"
        ];
```
