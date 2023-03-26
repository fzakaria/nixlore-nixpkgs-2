From: "ingon" <ingon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Sun, 26 Mar 2023 15:04:19 +0000
Message-ID: <223151.c1484123911@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1484123911
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to note, I do have `ansible` installed natively (e.g. through manjaro/arch package manager), and it shows:
```
$ ansible --version
ansible [core 2.14.2]
  config file = /etc/ansible/ansible.cfg
  configured module search path = ['/home/xxx/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /usr/lib/python3.10/site-packages/ansible
  ansible collection location = /home/xxx/.ansible/collections:/usr/share/ansible/collections
  executable location = /usr/bin/ansible
  python version = 3.10.9 (main, Dec 19 2022, 17:35:49) [GCC 12.2.0] (/usr/bin/python)
  jinja version = 3.1.2
  libyaml = True
```
And this is why I found strange that the same cannot run in `nix-shell` (and thought it could be nix's fault)

I have a little breakthrough tho, it seems it runs fine with: 
```
[nix-shell:~]$ LC_ALL=C.UTF-8 ansible --version
ansible [core 2.14.2]
  config file = /etc/ansible/ansible.cfg
  configured module search path = ['/home/xxx/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /nix/store/w0h7rbxxrvs2s51xh1sfd0z1bys6rcfv-python3.10-ansible-core-2.14.2/lib/python3.10/site-packages/ansible
  ansible collection location = /home/xxx/.ansible/collections:/usr/share/ansible/collections
  executable location = /nix/store/w0h7rbxxrvs2s51xh1sfd0z1bys6rcfv-python3.10-ansible-core-2.14.2/bin/ansible
  python version = 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] (/nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/bin/python3.10)
  jinja version = 3.1.2
  libyaml = True
```
