From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: updateScript GitHub API requests cap can lead to silent failures on r-ryantm upgrade attempts
Date: Thu, 23 Sep 2021 14:09:04 +0000
Message-ID: <139169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139169
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

updateScript GitHub API requests cap can lead to silent failures on r-ryantm upgrade attempts

### Description

GitHub has a [policy of capping API requests](https://docs.github.com/en/rest/overview/resources-in-the-rest-api#rate-limiting) capping unauthenticated requests per IP to 60/hr affecting `r-ryantm`.

### Solution

Authentication has to be done either by the client or transparently through a proxy (which is unavailable for the moment).

As the proxy solution is not provided (likely won't be), GitHub API requests on updateScripts should be authenticated by including the `GITHUB_TOKEN` credential.

To authenticate a curl request, add: `${GITHUB_TOKEN:+"-u ":$GITHUB_TOKEN""}`

This assures the authentication is only added when GITHUB_TOKEN is available. Otherwise it will be an anonymous request and be capped as mentioned. This is relevant when executing locally without a GITHUB_TOKEN defined.

As all GitHub API requests on updateScripts should be authenticated, it should be a required part of the review process or some abstraction should be defined for it.

A naive abstraction draft:
```
github_api_request $URLPATH, abstracting:

curl -s  ${GITHUB_TOKEN:+"-u ":$GITHUB_TOKEN""} -H "Accept: application/vnd.github.v3+json" "https://api.github.com/${URLPATH}"

Sample input:

URLPATH=repos/linode/linode-cli/tags

Outputing json.
```
Thoughts? Please provide ideas and details on how to improve the abstraction. I'm unsure of how this should be done.

### Questions
- Is problem relevant?
- Should an abstraction be used? Which one?
- Should change be propagate to nixpkgs? Which change? (Abstraction or no abstraction)

I volunteer myself to propagate the change to nixpkgs once it is defined. My goal here is to define what should be done.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139169
