From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-airflow: 2.5.0 -> 2.5.1
Date: Thu, 11 May 2023 07:26:40 +0000
Message-ID: <214565.c1543474408@nixpkgs.nixlore.dev>
In-Reply-To: <214565@nixpkgs.nixlore.dev>
References: <214565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214565#issuecomment-1543474408
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where do we do what exactly for Home Assistant?
> 
> Home Assistant is in a different boat, since it uses `buildPythonApplication` and is outside the python package set.

I was referring to this:

```
pkgs/top-level/all-packages.nix
1417:  apache-airflow = with python3.pkgs; toPythonApplication apache-airflow;
```

Airflow is both an application and a python package, and it's feasible to use it as a standalone app without necessarily having the module importable in a larger package set (e.g. people can use shell command tasks, and run a separate python interpreter from them if they want).

So my suggestion is to mark apache-airflow as broken in pythonPackages, add 'local' dependencies for flask-appbuilder et al. (if feasible without a huge amount of work), so that pkgs.apache-airflow can be made to work. Then hopefully the dependency issue resolves over time and we can remove the hacks and re-enable the python package.

Let me know if that makes sense. It's obviously far from ideal!
