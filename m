From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sun, 20 Sep 2020 10:00:39 +0000
Message-ID: <89731.c695768295@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695768295
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a wider discussion which should be done outside of this PR. As I've said, the `jdk = jdk11` pattern is already widespread (also for other packages).

IMO, having the versioned package as an argument in the derivation really is a step backwards. It makes overriding much less intuitive. JREs are generally backwards compatible, so if you want a newer version, you have to write strange thing like:

```
myapp.override { jdk8 = jdk11; }
```

as oposed to

```
myapp.override { jdk = jdk11; }
```

Or if you want a newer CUDA version for some machine learning library (if we'd use the same pattern as here):

```
pytorch.override { cudatoolkit_10_1 = cudatoolkit_11; }
```

So, to override any Java derivation, one would first need to read it to discover what jdk version is used. What is even worse, if e.g. the default version is changed from `jdk_8` to `jdk_11`, the overrides break for all downstream users.
