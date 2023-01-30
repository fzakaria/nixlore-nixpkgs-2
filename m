From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 30 Jan 2023 12:58:03 +0000
Message-ID: <105910.c1408587404@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1408587404
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for not replying soon...
> Kinda works for me. The table formatting is a bit off.

@SuperSandro2000 Sorry - That is on me. I tried to make a string more readable in the code and accidentally added some space padding to a couple of entries... Consider it fixed...

> The json output works but it could have more newlines in it for readability:

@Mic92 Right... We should probably just pipe the output through `jq` once more - that would directly pretty-print it as well including "syntax" highlighting.

Also I just realized that the `column` command has a `--json` flag, so maybe we can get rid of quite some sort of duplicate code where we prepare the output. Though this would be at the cost of less machine readable output:
Example difference between `column --json` and "hand generated" json
`column --table` output:
```json
  {
    "generation": "725",
    "build-date": "Mon 2023-01-30 09:49:02",
    "nixos version": "23.05.20230130.1ea79b6",
    "kernel": "6.1.7",
    "configuration revision": "1d171c75fc5bd6d30833ea05789bd4eac1c68831  (current)"
  },
```
vs hand generated JSON
```json
  {
    "generation": 725,
    "date": "2023-01-30T08:49:02Z",
    "nixosVersion": "23.05.20230130.1ea79b6",
    "kernelVersion": "6.1.7",
    "configurationRevision": "1d171c75fc5bd6d30833ea05789bd4eac1c68831",
    "current": true
  },
```
Differences:
- keys containing spaces might be a bit annoying to work with in JSON
- generations are numbers, not strings
- Date uses machine- vs. human-readable format
- the field of `current` for the generation is separated into its own column (could also be included in the table), and now is a boolean

Obviously one could also do it the other way around and generate the table from the JSON:
Example difference between `jq '@tsv'` and "hand generated" table
`| jq -r '.[] | [.generation, .date, .nixosVersion, .kernelVersion, .configurationRevision, .current] | @tsv' | column --separator $'\t' --table --table-columns "Generation,Build-date,NixOS version,Kernel,Configuration Revision"`

 ```
725         2023-01-30T08:49:02Z  23.05.20230130.1ea79b6  6.1.7   1d171c75fc5bd6d30833ea05789bd4eac1c68831  true
724         2023-01-26T15:08:56Z  23.05.20230124.5a740de  6.0.19  ac698fcffad2420d0ba555fdedaa1c9761350282  false
```
vs current
```
725         Mon 2023-01-30 09:49:02  23.05.20230130.1ea79b6  6.1.7   1d171c75fc5bd6d30833ea05789bd4eac1c68831  (current)
724         Thu 2023-01-26 16:08:56  23.05.20230124.5a740de  6.0.19  ac698fcffad2420d0ba555fdedaa1c9761350282
```
This version is most likely more versatile, because I am relatively sure that one can transform e.g. the boolean `current` to empty strings or `"(current)"` and probably one can also get the date into a more human readable format as well...
