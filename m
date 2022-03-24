From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Thu, 24 Mar 2022 22:53:28 +0000
Message-ID: <165636.c1078457727@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078457727
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, graphics drivers are a bit messy and there already *is* a layer of indirection there that packages don't know about, i.e. `/run/opengl-driver/` and the `libglvnd` and `libvulkan1` ICD loaders that are responsible for choosing the actual driver that is used at runtime. I wonder how feasible it would be to manipulate the list of available ICDs while making it seem to other packages like nothing changed?
