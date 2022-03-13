From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-26652
Date: Sun, 13 Mar 2022 19:05:52 +0000
Message-ID: <164009.rc825490785@nixpkgs.nixlore.dev>
In-Reply-To: <164009.patch.fcfedc78900b@nixpkgs.nixlore.dev>
References: <164009@nixpkgs.nixlore.dev> <164009.patch.fcfedc78900b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164009#discussion_r825490785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nats-server/2.6.0-CVE-2022-26652.patch b/pkgs/servers/nats-server/2.6.0-CVE-2022-26652.patch
> @@ -0,0 +1,40 @@
> [...]
> + 		if err != nil {
> + 			return nil, err
> + 		}
> +-		fpath := path.Join(sdir, filepath.Clean(hdr.Name))
> ++		if hdr.Typeflag != tar.TypeReg && hdr.Typeflag != tar.TypeRegA {
> ++			return nil, logAndReturnError()
> ++		}
> ++		fpath := filepath.Join(sdir, filepath.Clean(hdr.Name))

```suggestion
+		fpath := path.Join(sdir, filepath.Clean(hdr.Name))
```
