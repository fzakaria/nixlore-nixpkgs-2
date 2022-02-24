From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ZSH_AUTOSUGGEST_STRATEGY` array
Date: Thu, 24 Feb 2022 15:31:58 +0000
Message-ID: <161670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161670
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From <https://github.com/zsh-users/zsh-autosuggestions/blob/master/README.md>:

> ### Suggestion Strategy
>
> `ZSH_AUTOSUGGEST_STRATEGY` is an array that specifies how suggestions should be generated. The strategies in the array are tried successively until a suggestion is found. There are currently three built-in strategies to choose from:
>
> - `history`: Chooses the most recent match from history.
> - `completion`: Chooses a suggestion based on what tab-completion would suggest. (requires `zpty` module)
> - `match_prev_cmd`: Like `history`, but chooses the most recent match whose preceding history item matches the most recently executed command ([more info](src/strategies/match_prev_cmd.zsh)). Note that this strategy won't work as expected with ZSH options that don't preserve the history order such as `HIST_IGNORE_ALL_DUPS` or `HIST_EXPIRE_DUPS_FIRST`.
>
> For example, setting `ZSH_AUTOSUGGEST_STRATEGY=(history completion)` will first try to find a suggestion from your history, but, if it can't find a match, will find a suggestion from the completion engine.

Currently nixpkgs has `ZSH_AUTOSUGGEST_STRATEGY` as an [enum](https://github.com/NixOS/nixpkgs/blob/d013bbaab9d04c070b6c991d86c6a2590441eab5/nixos/modules/programs/zsh/zsh-autosuggestions.nix#L24).

We should either have `ZSH_AUTOSUGGEST_STRATEGY` as a nix list of enums, or just a string to allow the user to specify a zsh array.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161670
