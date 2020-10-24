From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 13:36:54 +0000
Message-ID: <101446.rc511456575@nixpkgs.nixlore.dev>
In-Reply-To: <101446.rc511437646@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev> <101446.rc511437646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#discussion_r511456575
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ptcollab/default.nix b/pkgs/applications/audio/ptcollab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    homepage = "https://yuxshao.github.io/ptcollab/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.all;
> +    # Requires Qt5.15
> +    broken = stdenv.hostPlatform.isDarwin;
> +  };
> +}

`insert_final_newline` means that we enforce a linefeed on the final line:
```
  };␊
}␊
```

and reject this:
```
  };␊
}
```

Currently this adding an _extra_ linefeed:
```
  };␊
}␊
␊
```
Some editors will automatically remove this anyway and we don't require it.
