From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: add modemManagerFlags option
Date: Thu, 10 Mar 2022 22:55:27 +0000
Message-ID: <162894.c1064591256@nixpkgs.nixlore.dev>
In-Reply-To: <162894@nixpkgs.nixlore.dev>
References: <162894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162894#issuecomment-1064591256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not particularly like this, since we will need to keep it in sync with the unit file. For it to be acceptable, we would need to define the `Exec` line in `modemmanager.passhtru` and add a check that it matches the unit file to `modemmanager.passhtru.tests`, see also `fwupd` package, where we do something similar.

But personally, I do not see much of a benefit over users who need this just setting `systemd.services.ModemManager.serviceConfig.ExecStart` themselves.
