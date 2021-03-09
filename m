From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: login not saved
Date: Tue, 09 Mar 2021 12:49:31 +0000
Message-ID: <115383.c793845056@nixpkgs.nixlore.dev>
In-Reply-To: <115383@nixpkgs.nixlore.dev>
References: <115383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115383#issuecomment-793845056
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in my case nothing has changed, every time I close the nextcloud I have to log in again the next time I open it.

I added this snippet to default.nix (similar to yours):

```
  qtWrapperArgs = [
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
  ];
```

Could anyone else validate?
