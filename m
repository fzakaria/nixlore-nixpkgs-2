From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage: errors from skopeo about --src-tls-verify (difficult to repro)
Date: Fri, 13 Aug 2021 00:56:42 +0000
Message-ID: <133515.c898072266@nixpkgs.nixlore.dev>
In-Reply-To: <133515@nixpkgs.nixlore.dev>
References: <133515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133515#issuecomment-898072266
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The work-around is also pretty clear: On the system where you are building the image, use`nix-shell -p nix-prefetch-docker` and fetch all the base images that you're using. This works because nix-prefetch-docker seems to be based on skopeo 1.3 for me for now... It probably be won't soon, though. /:
