From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pull OOMPolicy patches for sessions
Date: Sat, 14 Jan 2023 20:08:49 +0000
Message-ID: <210687.c1382904760@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687#issuecomment-1382904760
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I tried reading through the upstream issue report (which unfortunately was very heated tone-wise :-/)

The way I understand this, this is only a problem for desktop environments that don't open different applications in different (sub-)scopes, and those that do should be fine?

On my system (Gnome), I do have separate scopes for each application, so from my understanding, slack eating my memory shouldnt cause firefox to be killed as well?

```shell
$ systemd-cgls
[...]
│   │ │ ├─app-gnome-firefox-485810.scope (#175290)
│   │ │ │ → user.xdg.inactive-since: 1746440862781
│   │ │ │ ├─485810 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─485903 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─485964 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486000 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486078 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486081 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486724 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486752 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─486754 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─487269 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─487829 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─487951 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─488186 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ ├─488225 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ │ └─488289 /nix/store/qxmgaglpgcp3iapsnfzjfwc62pvaqkjh-firefox-108.0.1/>
│   │ │ ├─app-gnome-slack-1747613.scope (#114952)
│   │ │ │ → user.xdg.inactive-since: 1745490990564
│   │ │ │ ├─1747613 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747644 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747646 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747654 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747702 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747720 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747722 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ ├─1747764 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
│   │ │ │ └─1747856 /nix/store/02g9q08rxlfs21hl6cxabp91wmrp60wv-slack-4.29.149/>
```
