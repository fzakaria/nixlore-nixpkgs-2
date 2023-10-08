From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sun, 08 Oct 2023 06:02:53 +0000
Message-ID: <259240.c1751931471@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751931471
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thoughts, thanks for sharing!

I think I would consider a model where literal quoted keys are expected for dotted left hand sides (`{ "foo.bar" = ...; }`), and where the values are always `str`, because they are rendered to str anyway in the arguments to the executor (though I suppose you could get fancy with that, if you want, and ensure non-strs are converted automatically) -- that leads us to `attrsOf str` as the most simple and restrictive choice to start out with, and I think that's a good place to be design wise. :)
