From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Tue, 28 Jun 2022 14:18:30 +0000
Message-ID: <179406.c1168787743@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1168787743
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continue using `lib.getDev`? And the override can be trimmed to:

```
gdal = gdal.override {
  libmysqlclient = mysql // {
    dev = mysql;
  };
};
```

or even

```
gdal = gdal.override {
  libmysqlclient = mysql;
};
```

since `getDev` will pull the `dev` output only when present.
