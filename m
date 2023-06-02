From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smokeping cannot restart
Date: Fri, 02 Jun 2023 07:39:52 +0000
Message-ID: <228207.c1573296203@nixpkgs.nixlore.dev>
In-Reply-To: <228207@nixpkgs.nixlore.dev>
References: <228207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228207#issuecomment-1573296203
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this breakage after the 23.05 upgrade. ln -sf is dereferencing the target (/css is a directory) and attempting to add a new symlink inside. Changing to ln -snf (adding --no-deference) should be the minimal fix.
