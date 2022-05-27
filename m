From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment: add qt6 plugin prefix to profileRelativeSessionVariables
Date: Fri, 27 May 2022 13:21:43 +0000
Message-ID: <174904.c1139614753@nixpkgs.nixlore.dev>
In-Reply-To: <174904@nixpkgs.nixlore.dev>
References: <174904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174904#issuecomment-1139614753
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was a horrible mistake that has caused nothing but pain. We should make sure that Qt 6 packages are pure.

However input methods is a thing crucial to those who need it, and without a unified API for them, Qt plugins is the only way to make them work. Qt do have support for ibus bundled, but for the rest like fcitx5, there's no such luck. Another choice can be adding these as a dep of wrapQtAppsHook, given that they normally have a small closure size. However as mentioned by @milahu in https://github.com/NixOS/nixpkgs/issues/174828, this would bloat non gui qt applications, and we can not force everyone to add a long list of input methods to buildInputs when packaging qt applications.
