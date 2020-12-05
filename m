From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Sat, 05 Dec 2020 15:08:42 +0000
Message-ID: <105783.c739276578@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739276578
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some concerns regarding the preservation of settings. The `fetchFirefoxAddon` function generates a new `extid` depending on the hash of the extension url. I don't think firefox will show the settings of `abcdef@myext` to `qrstu@myext`.
> 
> My suggestion would be to use the extid from the manifest and complain if there are duplicates in it. Alternatively allow specifying the extid.

I opened up a pull request for this. Getting the extid from the addon is very complicated I would just stick to a fixed but unique name given by the user. 
https://github.com/NixOS/nixpkgs/pull/106000
