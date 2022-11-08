From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Tue, 08 Nov 2022 15:17:08 +0000
Message-ID: <176691.c1307383459@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#issuecomment-1307383459
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken our github runner’s access to the docker daemon:

```
 Got permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Post "http://%2Fvar%2Frun%2Fdocker.sock/v1.24/auth": dial unix /var/run/docker.sock: connect: permission denied
 ```
 
 I haven’t yet checked, but on first look the github runner does not have a user id anymore. 
 
 
 Please, *please* be more careful with stuff like this. Look at this commit, how is anybody expected to review this? https://github.com/NixOS/nixpkgs/commit/998083f2adb123f4bad30309f0994b9db9190b3d
