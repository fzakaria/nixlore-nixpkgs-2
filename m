From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: fix `projectReferences = [ ... ]`
Date: Sat, 27 May 2023 09:03:48 +0000
Message-ID: <234235.c1565290797@nixpkgs.nixlore.dev>
In-Reply-To: <234235@nixpkgs.nixlore.dev>
References: <234235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234235#issuecomment-1565290797
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading the test, are you sure this will verify the behavior of `projectReferences`? As currently it looks like its replacing the dependency with the same file.

Do you mean this part?
```
<ProjectReference Include="../library/Library.csproj" />
<PackageReference Include="ProjectReferencesTest.Library" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' " />
```
I'm doing it this way because that's the code that's suggested by the [buildDotnetModule documentation](https://nixos.org/manual/nixpkgs/unstable/index.html#packaging-a-dotnet-application), and I want the test to closely track real-word usage.

The `<ProjectReference>` will not be used, because the `application` derivation does not have access to the `library` source code (due to the `src = ./application`).
