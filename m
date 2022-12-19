From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Mon, 19 Dec 2022 00:08:07 +0000
Message-ID: <170805.c1356910706@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1356910706
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked! Thanks for the assistance there. :3

---

edit: I did also have to manually make the `/var/lib/pleroma/static` folder for pleroma_ctl to write robots.txt into, otherwise the whole generation was failing.
```sh
Do you want to deduplicate uploaded files? (y/n) [n] y
** (File.Error) could not make directory (with -p) "/var/lib/pleroma/static": no such file or directory
    (elixir 1.13.4) lib/file.ex:316: File.mkdir_p!/1
    (elixir 1.13.4) lib/enum.ex:1593: Enum."-map/2-lists^map/1-0-"/2
    (pleroma 2.4.3) lib/mix/tasks/pleroma/instance.ex:250: Mix.Tasks.Pleroma.Instance.run/1
    (stdlib 3.17) erl_eval.erl:685: :erl_eval.do_apply/6
    (elixir 1.13.4) lib/code.ex:404: Code.validated_eval_string/3
```
For anyone else that may encounter this: just make sure that the directory you tell `pleroma_ctl gen` to use for static files actually exists first. I thought I was safe using the default. >.>;
