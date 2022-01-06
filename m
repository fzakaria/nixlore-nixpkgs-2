From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Thu, 06 Jan 2022 21:54:46 +0000
Message-ID: <153749.c1006962382@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1006962382
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they run ts-node in dev mode to have automatic refresh.

their dockerfile however references a main.js
https://github.com/nocodb/nocodb/blob/master/packages/nocodb/Dockerfile#L28
Since main.js is not included in the repo, there is a possibility it's built by the project. If after building the project it's still not there, then I would try using `node` with `docker/index.js` which seem to do the same as the docker.ts file.
