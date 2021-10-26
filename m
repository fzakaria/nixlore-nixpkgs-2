From: "maciej-trebacz" <maciej-trebacz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk crashes on Apple M1
Date: Tue, 26 Oct 2021 06:16:22 +0000
Message-ID: <135045.c951596949@nixpkgs.nixlore.dev>
In-Reply-To: <135045@nixpkgs.nixlore.dev>
References: <135045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135045#issuecomment-951596949
X-GitHub-Login: maciej-trebacz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin is there a way to mitigate that somehow? I'm on an M1 machine and gcloud CLI when installed via their installer works fine, it just doesn't work under Nix. I have a suspicion that the reason is my Python installation is actually x86_64 (which I checked using `file /usr/local/bin/python3`) while the Python and all the libraries Nix installes are arm64. Maybe a workaround for this bug could be making Nix install an x86_64 version of Python and all the libraries as a dependency of google-cloud-sdk on M1 machines?
