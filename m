From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reach back to upstream on .pc file breakage from systemd/systemd#17009
Date: Sat, 02 Jan 2021 00:39:55 +0000
Message-ID: <106351.c753410342@nixpkgs.nixlore.dev>
In-Reply-To: <106351@nixpkgs.nixlore.dev>
References: <106351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106351#issuecomment-753410342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked just fine before. `pkg-config` is explicitly designed with this use case and Meson also supports it. See also “Using variables from pkg-config files” section in https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/ for more information about this practice.

In my experience when working on pkg-config files with upstreams and reading various issues and discussions on GNOME and Freedesktop projects, there are two main reasons why options are introduced:

- wanting to allow builds without the pkg-config file installed, especially when the project only depends on systemd or other package for getting a variable from the pc file
- less often, not being aware of the pkg-config’s `--define-variable` flag
