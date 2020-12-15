From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old cp argument breaks dwarf fortress
Date: Tue, 15 Dec 2020 20:12:17 +0000
Message-ID: <106838.c745539190@nixpkgs.nixlore.dev>
In-Reply-To: <106838@nixpkgs.nixlore.dev>
References: <106838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106838#issuecomment-745539190
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have busybox in path, and the wrapper uses cp expecting gnu coreutils cp. The wrapper should start by adding coreutils (and possibly other utils used in the script) to the PATH.
