From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 11:32:53 +0000
Message-ID: <126477.c889831962@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889831962
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, first of all I noticed that omnisharp was partially working before. The autocompletion seemed to mostly work for local variables & basic system libraries (e.g. `string.Compare`) but everything from NuGet & types from local project imports weren't autocompleted.
After upgrading to the new nixpkgs build of omnisharp (1.37.12) this seems to have remained the same.

I noticed some new errorrs in the `omnisharp` output. I don't think I've had these before:
```
{"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.ProjectLoader","Message":"This project targets .NET 5.0 but the currently used MSBuild is not compatible with it - MSBuild 16.8+ is required. To
solve this, run OmniSharp on its embedded Mono (e.g. 'omnisharp.useGlobalMono':'never' in C# Extension for VS Code) or, if running on global Mono installation, make sure at least Mono 6.13 is installed on your mac
hine (https://mono-project.com/download/). Alternatively, add 'omnisharp.json' to your project root with the setting { \"msbuild\": { \"useBundledOnly\": true } }."},"Seq":225,"Type":"event"}
```

I've updated https://github.com/felschr/omnisharp-nix-issue with the new omnisharp. E.g. in `Controllers/WeatherForecastController.cs` trying to access any properties on `_logger` will not autocomplete, for the same reason `using Microsoft.Extensions.Logging;` also can't be autocompleted. The `Microsoft` namespace only has a single member completed: `Microsoft.Win32`.

note: sorry for the closing, reopening & multiple messages. GitHub showed me some popup that I couldn't close, and I accidentally closed the issue somehow while trying to close the popup 😅.
