From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow : fails to query SGE queue
Date: Tue, 04 Oct 2022 20:54:13 +0000
Message-ID: <192396.c1267567637@nixpkgs.nixlore.dev>
In-Reply-To: <192396@nixpkgs.nixlore.dev>
References: <192396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192396#issuecomment-1267567637
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I have the same issue with both nextflow executable and nextflow script.  It looks like Java cannot get the user name properly with nix. 
A workaround is to enforce the username to nextflow by prefixing nextflow runs with `NFX_OPTS=-D"user.name=apraga"`

I've tried to change the derivation with a wrapper like 
```

    wrapProgram $out/bin/nextflow --prefix PATH : ${pkgs.lib.makeBinPath oldAttrs.buildInputs} \
--set NXF_OPTS '-D"user.name='"`id -u -n`"
```

But it does not work
