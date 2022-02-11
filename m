From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub runner failing
Date: Fri, 11 Feb 2022 09:04:03 +0000
Message-ID: <158970.c1035999504@nixpkgs.nixlore.dev>
In-Reply-To: <158970@nixpkgs.nixlore.dev>
References: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1035999504
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch Thank you so much for your reply!

 It is working better now. I am running my GitHub Runners with:
```sh
RUNNER_ROOT="$(pwd)" config.sh --url <url> --token <token>
```
It configures and starts the runner without much issues. However, it seems that the environment cannot be loaded:
```console
touch: cannot touch '.env': Permission denied
./env.sh: line 37: .path: Permission denied
./env.sh: line 32: .env: Permission denied
./env.sh: line 32: .env: Permission denied
```
This seems to export my current environment to the runner, I am not sure how important it is. But even with this setup, my GitHub runners run into issues trying to invoke `nix-shell` within the Action script itself:
![image](https://user-images.githubusercontent.com/15990242/153563507-d68367ff-ba57-4524-b91c-43b1d9ff0289.png)

I believe this is related to the `.env.sh` having permission denied since it cannot inject my `LD_PATH` for `nix-shell` to use, but I could be mistaken.

I have tried running the GitHub Action Runner manually (downloading from GitHub and extracting tarball etc), and it works (with `nix-shell` without problem).

Again, I really appreciate such a fast reply and thank you for your time!
