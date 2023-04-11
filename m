From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Tue, 11 Apr 2023 10:34:14 +0000
Message-ID: <220890.c1503083697@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-1503083697
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is to run the lv2 in jalv.
Here is a fuzzy lv2 launcher I use:
```bash
flv2 () {
        lv2ls | fzf --query="$*" --no-sort --reverse --tiebreak=index --no-multi --preview "lv2info {}" --header "enter to run, alt-y to copy url" --bind "enter:execute:jalv.gtk {}" --bind 'alt-y:execute:echo {} | xclip'
}
```

Just run ``flv2`` and a list of your installed plugins apears in ``fzf``.
You can now type parts of the name to narrow it down.
Enter will run the plugin.
