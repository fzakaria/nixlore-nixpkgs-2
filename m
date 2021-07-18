From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buggy spellCheckerLanguage option in signal-desktop/default.nix
Date: Sun, 18 Jul 2021 16:12:06 +0000
Message-ID: <113346.c882080598@nixpkgs.nixlore.dev>
In-Reply-To: <113346@nixpkgs.nixlore.dev>
References: <113346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113346#issuecomment-882080598
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I wrote this issue, behavior have changed. With the overlay
```
signal-desktop = super.signal-desktop.override { spellcheckerLanguage = "fr_ANY"; };
```
Signal Desktop still builds, but the selected language doesn't apply in the UI.
```
{"level":30,"time":"2021-07-18T15:53:09.419Z","pid":692415,"hostname":"sona","msg":"spellcheck: user locale: en-US"}
{"level":30,"time":"2021-07-18T15:53:09.419Z","pid":692415,"hostname":"sona","msg":"spellcheck: available spellchecker languages:  [\"af\",\"bg\",\"ca\",\"cs\",\"cy\",\"da\",\"de\",\"de-DE\",\"el\",\"en-AU\",\"en-CA\",\"en-GB\",\"en-GB-oxendict\",\"en-US\",\"es\",\"es-419\",\"es-AR\",\"es-ES\",\"es-MX\",\"es-US\",\"et\",\"fa\",\"fo\",\"fr\",\"fr-FR\",\"he\",\"hi\",\"hr\",\"hu\",\"hy\",\"id\",\"it\",\"it-IT\",\"ko\",\"lt\",\"lv\",\"nb\",\"nl\",\"pl\",\"pt\",\"pt-BR\",\"pt-PT\",\"ro\",\"ru\",\"sh\",\"sk\",\"sl\",\"sq\",\"sr\",\"sv\",\"ta\",\"tg\",\"tr\",\"uk\",\"vi\"]"}
{"level":30,"time":"2021-07-18T15:53:09.420Z","pid":692415,"hostname":"sona","msg":"spellcheck: setting languages to:  [\"en-US\"]"}
```
