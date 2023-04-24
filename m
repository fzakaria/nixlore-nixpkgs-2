From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 18:31:28 +0000
Message-ID: <227890.c1520640783@nixpkgs.nixlore.dev>
In-Reply-To: <227890@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#issuecomment-1520640783
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> I patched the webroot as well, can you access it correctly on localhost:5000?
It might be a problem with my configuration, but I get the following error and the page does not render.

Can confirm it does work, I have using the following `config/appsettings.json`:
```json
{
  "TokenKey": "AaMPA4t6vVslVCfpucZ7FRtuCsplOb5jDOMtNetXtwbbKpD2azj34jyDMzGFtmi2VwCmCFD3CWcHOQ6idf9vkPMy20Kb35Ms\u002BVW7D2Gbcrt1YJS4E32uhDcUML\u002B/MzR8KLOS6HhI0UZvuJlFlEWy5UDo9pBzU2LJVkn\u002B13JpV88=",
  "Port": 5000
}
```
![image](https://user-images.githubusercontent.com/5727578/234084071-a98f9072-c646-4fe7-b6ae-94ca809892f8.png)

---

Related: The fact that the user has to write appsettings.json manually (and the fact that is mutable) is a pain, but it seems there's no good way to solve it with packaging (this would be in the scope of a NixOS module, I think). Perhaps a patch to upstream adding support for env vars and/or automatically generating the json file would be better.
