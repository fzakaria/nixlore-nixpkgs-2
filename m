From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose_1 - (python import) no module named 'compose'
Date: Sat, 18 Feb 2023 20:36:13 +0000
Message-ID: <216671.c1435764005@nixpkgs.nixlore.dev>
In-Reply-To: <216671@nixpkgs.nixlore.dev>
References: <216671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216671#issuecomment-1435764005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```yaml
>           environment.systemPackages = with pkgs; [
>             (python3.withPackages (ps: with ps; [
>               docker
>               pkgs.docker-compose_1
>             ]))
>           ];
> ```

That will not work. You need to use a docker-compose from pythonPackages. If that does not exist yet, the attr needs to be added, maybe with toPythonModule.
