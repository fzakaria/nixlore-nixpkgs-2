From: "rinigus" <rinigus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 08:24:04 +0000
Message-ID: <108354.c783999404@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-783999404
X-GitHub-Login: rinigus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on getting OSM Scout Server and Pure Maps into NixOS. I can see that you incorporated libosmscout backend as well. As I am using very old version of it (as newer versions break API once in a while) and has stated that this backend is deprecated, I suggest to skip it when you package for NixOS. This would allow you later to use newer libosmscout library, if the apps using it will get traction. Otherwise, we will have a conflict over libosmscout version.

Alteranative is to package it as you did and be ready to disable the backend in OSM Scout Server as soon as libosmscout will be updated to newer versions.
