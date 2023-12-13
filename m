From: "sanmai-NL" <sanmai-NL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage deletes base image's /bin directory
Date: Wed, 13 Dec 2023 18:47:54 +0000
Message-ID: <110696.c1854525381@nixpkgs.nixlore.dev>
In-Reply-To: <110696@nixpkgs.nixlore.dev>
References: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696#issuecomment-1854525381
X-GitHub-Login: sanmai-NL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hhoeflin 
> runAsRoot is a bash script that will run as root in an environment that overlays the existing layers of the base image with the new resulting layer, including the previously copied contents derivation. This can be similarly seen as RUN ... in a Dockerfile.

`runAsRoot` does not run in the context of your builder host, but in the temporary build container itself. So you can run things as root freely.
