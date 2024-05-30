From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blade-formatter: init at 1.41.1
Date: Thu, 30 May 2024 01:52:04 +0000
Message-ID: <260000.c2138529289@nixpkgs.nixlore.dev>
In-Reply-To: <260000@nixpkgs.nixlore.dev>
References: <260000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260000#issuecomment-2138529289
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few additional notes.
1. `meta.mainProgram = "blade-formatter";` (so that it can be used with `lib.getExe pkgs.blade-formatter` instead of `lib.getExe' pkgs blade-formatter "blade-formatter"`
2. format with [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc) (seems to be the new trend)

Tested basic blade file and worked as expected.
```
<x-layout> <x-slot:heading>Job</x-slot:heading> <h2 class="font-bold text-lg">{{ $job->title }}</h2> <p>Salary: {{$job->salary}}</p> @can('edit', $job) <p class="mt-6"> <x-button href="/jobs/{{ $job->id }}/edit">Edit Job</x-button> </p> @endcan </x-layout>
```
```
<x-layout> <x-slot:heading>Job</x-slot:heading>
    <h2 class="font-bold text-lg">{{ $job->title }}</h2>
    <p>Salary: {{ $job->salary }}</p> @can('edit', $job)
        <p class="mt-6"> <x-button href="/jobs/{{ $job->id }}/edit">Edit Job</x-button> </p>
    @endcan
</x-layout>
```
