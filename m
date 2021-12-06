From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 15:23:10 +0000
Message-ID: <140860.c986878479@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986878479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal has it because bash runs shell initialization code (e.g. `/etc/profile`). Your session will have or lack the environment variable depending on how it is initialised. For example, it will be present if your login shell sources `/etc/profile`. But display-manager (GDM) can filter it out.

#126832 will likely fix it as `environment.sessionVariables` should be set by PAM so those will probably be exposed in the session environment. But again, one never knows with environment variables.
