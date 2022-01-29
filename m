From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swag: enable automatic updating by r-ryantm
Date: Sat, 29 Jan 2022 05:47:22 +0000
Message-ID: <156811.c1024841637@nixpkgs.nixlore.dev>
In-Reply-To: <156811@nixpkgs.nixlore.dev>
References: <156811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156811#issuecomment-1024841637
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please feel free to open some PR to manually bump the package if you think r-ryantm is "too slow" for you, we try to merge fast if maintainer of the package can help with testing and provide positive feedback.

Actually I am not against updateScript addition, by the way if you relies on updateScript to do the update locally, I think nix-update-script should actually work:

```nix
passthru = {
  updateScript = nix-update-script {
    attrPath = pname;
  };
};
```

But I think adding an updateScript will not make r-ryantm check this package more frequent and you still have to track update for this package yourself if you wish to keep it **always** up to date (and feel free to add yourself as maintainer!)

---

https://r.ryantm.com/log/github/go-swag/ shows that r-ryantm's last visit for this package is on 2022-01-24 and it is just 5 days ago and this PR isn't merged yet at that time.
