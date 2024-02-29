From: "jarmos-san" <jarmos-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Thu, 29 Feb 2024 10:26:17 +0000
Message-ID: <223151.c1970836949@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1970836949
X-GitHub-Login: jarmos-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating and attempting to fix a similar concern I had, I stumbled across [this comment](https://github.com/ansible/ansible/issues/78283#issuecomment-1188345809) which states:

> The `python` docker image you are using ships with the `C.UTF-8` locale but not `en_US.UTF-8` locale. Currently ansible-test effectively requires `en_US.UTF-8` by exporting that via the `LC_ALL` environment variable.

I know the solution which worked for me might not be related to `nix` at all but since this thread shows up high up on the Google SERP, I'm going to share it. So, adding the following line to my `~/.zshrc` (or `~/.bashrc` file in case you use Bash) and then reloading the shell fixed it for me:

```zsh
# Add the line to ~/.zshrc
export LC_ALL=en_US.UTF-8
```

And then run:
```console
$ source ~/.zshrc
$ ansible --version
ansible [core 2.16.4]
  config file = None
  configured module search path = ['/home/space/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /home/linuxbrew/.linuxbrew/Cellar/ansible/9.3.0/libexec/lib/python3.12/site-packages/ansible
  ansible collection location = /home/space/.ansible/collections:/usr/share/ansible/collections
  executable location = /home/linuxbrew/.linuxbrew/bin/ansible
  python version = 3.12.2 (main, Feb  6 2024, 20:19:44) [GCC 11.4.0] (/home/linuxbrew/.linuxbrew/Cellar/ansible/9.3.0/libexec/bin/python)
  jinja version = 3.1.3
  libyaml = True
