From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Tue, 19 Oct 2021 17:38:46 +0000
Message-ID: <141813.c946951159@nixpkgs.nixlore.dev>
In-Reply-To: <141813@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#issuecomment-946951159
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging, I found out that the error comes from the command (expanded):
`/nix/store/142yd07fp73i537ix4hrscvf6zgfq1y8-mfcj5320dwlpr-3.0.1-1/opt/brother/Printers/mfcj5320dw/lpd/brmfcj5320dwfilter -pi /nix/store/142yd07fp73i537ix4hrscvf6zgfq1y8-mfcj5320dwlpr-3.0.1-1/opt/brother/Printers/mfcj5320dw/inf/paperinfij2 -rc /nix/store/142yd07fp73i537ix4hrscvf6zgfq1y8-mfcj5320dwlpr-3.0.1-1/opt/brother/Printers/mfcj5320dw/inf/brmfcj5320dwrc`
The culprit then seems to be `brmfcj5320dwfilter`. Unfortunately it's a compiled file, so I have no idea how to fix this.
